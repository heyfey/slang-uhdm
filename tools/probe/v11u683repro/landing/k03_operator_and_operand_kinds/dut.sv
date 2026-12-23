package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
  localparam int Q = 1;
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG, parameter cfg_t pu = CFG)
  (input logic a, output logic [19:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    if (pt.Y == Q)              begin : m_param    assign o[i]      = a; end
    if (pt.Y == pu.Y)           begin : m_member   assign o[2 + i]  = a; end
    if (pt.Y >= 1)              begin : ge         assign o[4 + i]  = a; end
    if ((pt.Z >> 1) == 1)       begin : shift      assign o[6 + i]  = a; end
    if (pt.X == 0 && pt.Y == 1) begin : and_two    assign o[8 + i]  = a; end
    if (!(pt.Y == 2))           begin : not_eq     assign o[10 + i] = a; end
    if (pt.Y + i == 1 + i)      begin : with_genvar assign o[12 + i] = a; end
    if ((pt.Y == 1) ? 1'b1 : 1'b0) begin : tern    assign o[14 + i] = a; end
    if (pt.Y === 5'd1)          begin : sized      assign o[16 + i] = a; end
    if (pt.Y ** 2 == 1)         begin : power      assign o[18 + i] = a; end
  end
endmodule
