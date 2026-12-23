// § unionTaggedTs511 (abstention) — a plain union carries no vpiTagged
module top();
  typedef union packed { logic [3:0] a; logic [3:0] b; } u_t;
  u_t t;
  initial t.a = 4'd1;
endmodule
