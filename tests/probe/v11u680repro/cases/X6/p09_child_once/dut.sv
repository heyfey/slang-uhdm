module ch(output logic [7:0] o);
  logic [1:0][3:0] cv = '{default: 4'hC};
  assign o = cv;
endmodule
module top(output logic [7:0] o);
  ch c(.o(o));
endmodule
