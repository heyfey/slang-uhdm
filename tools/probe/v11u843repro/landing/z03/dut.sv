`define W 8 // width
`define V 4
`define X 6  
`define LIT(n) n'h1
`define TWICE `W 'hA5
module y03 #(parameter [`W-1:0] P = `W'b01100011,
             parameter Q = `V'hC) (input logic [`W-1:0] a, output logic [`W-1:0] o);
  localparam L = `W'd12;
  localparam M = `LIT(5);
  localparam N = `TWICE;
  localparam R = `X'o17;
  logic [`W-1:0] r;
  wire [`W-1:0] w = `W'hF0;
  assign o = a ^ `W'b00001111;
  always_comb begin
    case (a)
      `W'h01: r = `W'h10;
      `V'h2: r = `W 'h20;
      default: r = `W'h00;
    endcase
  end
  leaf #(.K(`W'h3C)) u (.i(`V'b1010), .o());
endmodule
module leaf #(parameter K = 0) (input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
