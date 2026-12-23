interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p, output logic [A-1:0] o); assign o = p.a[A-1:0]; endmodule
module dut (output logic [4:0] o); itf #(8) x (); leaf u (.p(x), .o(o)); endmodule
