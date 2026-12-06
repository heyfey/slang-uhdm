interface bus; logic [7:0] d; task automatic put(input logic [7:0] x); d = x; endtask endinterface
module a(interface p); initial p.put(8'h3); endmodule
module top; bus i(); a u(.p(i)); endmodule
