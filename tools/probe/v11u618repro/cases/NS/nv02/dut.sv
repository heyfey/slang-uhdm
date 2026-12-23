module dut #(parameter type T = logic [3:0], parameter logic [3:0] P = '0) (output logic [3:0] a);
   assign a = P;
endmodule
module top(output logic [3:0] o);
   parameter logic [3:0] X = '{0, 1, 0, 1};
   dut #(.P(~X)) u_dut(.a(o));
endmodule
