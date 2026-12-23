module dut(output logic [1:0] a);
   parameter int size = 2;
   parameter bit [size-1:0] P = 0;
   assign a = P;
endmodule
module top(output logic [1:0] o);
   parameter logic [1:0] X = '{0, 1};
   dut #(.size(2), .P({X})) u_dut(.a(o));
endmodule
