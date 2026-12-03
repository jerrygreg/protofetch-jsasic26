// Simple clock divider, Raspberry Pi PIO (RP2040) style.
//
// The divider value is a fixed-point number: div_i is the integer part and
// frac_i is the fractional part (1.0 == 2**FracWidth). An accumulator counts
// down by 1.0 every clk_i cycle; when it would go negative it is reloaded with
// {div_i, frac_i} and a tick is produced.
//
// Output period: div_i + 1 + frac_i / 2**FracWidth cycles of clk_i.
//   div_i = 0, frac_i = 0 -> bypass (a tick every cycle)
//   div_i = 1, frac_i = 0 -> a tick every 2 cycles
//   div_i = 0, frac_i = 0.5 (frac_i = 2**(FracWidth-1)) -> every 1.5 cycles on average
module clock_div #(
    parameter int unsigned BitWidth  = 16, // input bitwidth of the integer div amount
    parameter int unsigned FracWidth = 8   // bitwidth of the fractional part added to div
) (
    input  logic                 clk_i,
    input  logic                 rst_i,    // synchronous reset
    input  logic [BitWidth-1:0]  div_i,    // integer amount to divide the clock by
    input  logic [FracWidth-1:0] frac_i,   // fractional part added to the div amount
    output logic                 tick_o,   // one clk_i cycle pulse every divided period
    output logic                 clk_div_o // toggles every period (f_out = f_clk / (2 * period))
);

    localparam int unsigned AccWidth = BitWidth + FracWidth;

    logic [AccWidth-1:0] count_q;

    // The accumulator only ever decrements by 1.0 (2**FracWidth), so it has
    // "gone negative" exactly when its integer part is zero.
    logic reload;
    assign reload = (count_q[AccWidth-1:FracWidth] == '0);

    always_ff @(posedge clk_i) begin
        if (rst_i) begin
            count_q   <= '0;
            tick_o    <= 1'b0;
            clk_div_o <= 1'b0;
        end else if (reload) begin
            count_q   <= {div_i, frac_i}; // top up with the divider value
            tick_o    <= 1'b1;
            clk_div_o <= ~clk_div_o;
        end else begin
            count_q <= count_q - (2**FracWidth); // count down by 1.0
            tick_o  <= 1'b0;
        end
    end

endmodule
