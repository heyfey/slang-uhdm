module top(output [6:0] o);
  parameter [96:0] P = 97'd6;
  reg [P:0] v;
  assign o = v;
endmodule
