module core #(parameter int W = 8) (output logic [W-1:0] o);
  localparam logic [W-1:0] RC [2] = '{default: 1'b1};
  assign o = '0;
endmodule
module top(output logic [7:0] o1, output logic [3:0] o2);
  core #(.W(8)) u1(.o(o1));
  core #(.W(4)) u2(.o(o2));
endmodule
