interface itf #(parameter int W = 99) (); logic [W-1:0] a; endinterface
module leaf (itf p, output logic o); assign o = ^p.a; endmodule
module dut #(parameter int W = 8) (output logic o); itf #(5) u (); leaf l (.p(u), .o(o)); endmodule
