interface inner; logic v; endinterface
interface outer; inner in(); endinterface
module a(interface p); assign p.v = 1'b1; endmodule
module top; outer o(); a u(.p(o.in)); endmodule
