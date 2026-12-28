`define W 8 // a comment
module top #(parameter [7:0] P = `W'd200) (output [7:0] o);
  assign o = P;
endmodule
