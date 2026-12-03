// Systemverilog top to the project, wrapped by the project.v verilog top.
module top (
    // SPI interface
    input  logic sclk_i,
    input  logic css, 
    input  logic mosi,
    //MISO exists, will be cofigured with out.

    // Custom input outputs
    output logic [6:0] out,
    input logic [4:0] in,
    input  wire [7:0] io_in,   // IOs: Input path
    output wire [7:0] io_out,  // IOs: Output path
    output wire [7:0] io_oe,
    


);
    // out configures with mosi.
    

    
endmodule 
