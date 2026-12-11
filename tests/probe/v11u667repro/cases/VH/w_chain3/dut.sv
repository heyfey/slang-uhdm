interface ifw; logic [3:0] v; modport m(input v); endinterface
module sub(ifw.m p [2], output logic [3:0] o); assign o = p[0].v; endmodule
module mid(output logic [3:0] o); ifw a [2] (); if (1) begin : g sub u (.p(a), .o(o)); end endmodule
module upper(output logic [3:0] o); mid m(.o(o)); endmodule
module top(output logic [3:0] o); upper u(.o(o)); endmodule
