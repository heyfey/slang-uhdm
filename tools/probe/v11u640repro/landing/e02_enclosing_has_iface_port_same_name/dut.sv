interface itf #(parameter int W = 99) (); logic [W-1:0] a; endinterface
module mid #(parameter int W = 8) (itf p); itf #(5) inner (); assign inner.a = p.a[4:0]; endmodule
module dut (); itf #(7) top_if (); mid m (.p(top_if)); endmodule
