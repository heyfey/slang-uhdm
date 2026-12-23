module top (input logic [1:0] i, output logic [2:0] o);
  mb u_mb (.i(i), .o(o[0]));
  mc u_mc (.i(i[0]), .o(o[1]));
  md u_md (.i(i), .o(o[2]));
endmodule
