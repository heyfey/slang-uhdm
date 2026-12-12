module top (input logic [3:0] d, output logic [3:0] q);
  always_comb begin
    struct { struct { logic [3:0] a; logic c; } slot[2]; logic v; } t;
    t = '{slot: '{'{a: d, c: 1'b0}, '{a: ~d, c: 1'b1}}, v: 1'b1};
    q = t.slot[1].a;
  end
endmodule
