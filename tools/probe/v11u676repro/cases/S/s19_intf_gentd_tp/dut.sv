interface ifc #(parameter type T = logic [3:0]) (input logic [7:0] d);
  logic [7:0] c;
  if (1) begin : g
    typedef struct packed { T a; logic [3:0] b; } gen_t;
    gen_t j;
    always_comb j = d;
    assign c = j;
  end
endinterface
module top (input logic [7:0] d, output logic [7:0] c);
  ifc i (.d(d));
  assign c = i.c;
endmodule
