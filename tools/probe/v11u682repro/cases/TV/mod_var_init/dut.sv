module top(input logic [7:0] pf, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
  var t a [2] = '{default: '0};
  assign a[0] = pf;
  assign o = a[0];
endmodule
