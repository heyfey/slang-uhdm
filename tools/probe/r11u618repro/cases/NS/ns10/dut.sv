module dut(output logic [1:0] a);
   parameter P = 1 + 1;
   assign a = P;
endmodule
module top(output logic [1:0] o);
   parameter logic [1:0] X = '{0, 1};
   dut #(.P(~X)) u_dut(.a(o));
endmodule
