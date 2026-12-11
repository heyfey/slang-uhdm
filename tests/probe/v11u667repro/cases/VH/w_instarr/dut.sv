interface ifw; logic [3:0] v; modport m(input v); endinterface
module sub(ifw.m p [2], output logic [3:0] o); assign o = p[0].v; endmodule
module top(output logic [7:0] o); ifw a [2] (); if (1) begin : g sub u [2] (.p(a), .o(o)); end endmodule
