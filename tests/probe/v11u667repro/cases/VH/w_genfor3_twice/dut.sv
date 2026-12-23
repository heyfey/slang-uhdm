interface ifw; logic [3:0] v; modport m(input v); endinterface
module sub(ifw.m p [2], output logic [3:0] o); assign o = p[0].v; endmodule
module mid(output logic [3:0] o [3]); ifw a [2] (); for (genvar k = 0; k < 3; k++) begin : g sub u (.p(a), .o(o[k])); end endmodule
module top(output logic [3:0] o [3], output logic [3:0] q [3]); mid m0(.o(o)); mid m1(.o(q)); endmodule
