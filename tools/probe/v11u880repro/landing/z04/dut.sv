// landing 880 z04: a struct typedef shadowed in a nested scope; an interface inside a module's port list
typedef struct packed { logic [3:0] a; logic [3:0] b; } t_t;
interface bus_if; logic [7:0] d; logic v; modport src (output d, v); modport dst (input d, v); endinterface
module leaf (bus_if.dst p, output [7:0] o);
  assign o = p.v ? p.d : 8'd0;
endmodule
module dut (input [7:0] x, output [7:0] y, output [7:0] o);
  t_t s;
  assign s = x;
  if (1) begin : blk
    typedef struct packed { logic [7:0] a; } t_t;
    t_t s;
    assign s.a = x;
    assign y = s.a;
  end
  bus_if b ();
  assign b.d = {s.b, s.a};
  assign b.v = 1'b1;
  leaf u (.p(b), .o(o));
endmodule
