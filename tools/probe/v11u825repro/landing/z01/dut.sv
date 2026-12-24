interface cnt_if ();
  int cnt;
  logic [3:0] arr [4];
  modport m (output cnt, output arr);
endinterface
module child ();
  int x;
  logic [7:0] v [2];
  struct packed { logic [3:0] hi; logic [3:0] lo; } s;
endmodule
module mid (cnt_if.m ip, output logic [7:0] o);
  child c ();
  int j;
  initial begin
    for (ip.cnt = 0; ip.cnt < 3; ip.cnt = ip.cnt + 1) o = 8'(ip.cnt);
    for (c.x = 1; c.x < 4; c.x = c.x + 1) o = o + 8'd1;
    for (c.v[0] = 8'd0; c.v[0] < 8'd2; c.v[0] = c.v[0] + 8'd1) o = o ^ c.v[0];
    for (c.s.lo = 4'd0; c.s.lo < 4'd3; c.s.lo = c.s.lo + 4'd1) o = o + 8'd2;
    for (j = 0; j < 2; j = j + 1) ip.arr[j] = 4'd1;
  end
endmodule
module top (output logic [7:0] o, output logic [7:0] p);
  cnt_if i0 ();
  cnt_if i1 ();
  mid u0 (.ip(i0), .o(o));
  mid u1 (.ip(i1), .o(p));
endmodule
