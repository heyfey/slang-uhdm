interface itf #(parameter int A = 16, parameter type T = int) (); logic [A-1:0] a; T u; endinterface
module leaf #(parameter int A = 5) (itf p, output logic o); assign o = ^p.u; endmodule
module dut (output logic o); itf #(8) x (); leaf u (.p(x), .o(o)); endmodule
