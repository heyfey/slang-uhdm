package p;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } pa_t;
  parameter bit [BW-1:0] Bank = 0;
  parameter bit [1:0] Sel = 1;
  parameter bit [PW-1:0] PgA = 1;
  parameter bit [PW-1:0] PgB = 2;
  parameter bit [PW-1:0] PgC = 3;
  parameter pa_t Arr [2] = '{ '{sel: Sel, addr: {Bank, PgA}}, '{sel: Sel, addr: {Bank, PgB}} };
  parameter pa_t Iso = '{sel: Sel, addr: {Bank, PgC}};
endpackage
module m_hdr import p::*; #(parameter logic [BW-1:0] B = 0) (input logic [3:0] i, output logic [3:0] q);
  for (genvar k = 0; k < 4; k++) begin : g
    localparam pa_t Cur = '{sel: 2'd1, addr: {B, PW'(k)}};
    if (Cur == Arr[0]) begin : ga
      assign q[k] = i[k];
    end else if (Cur == Iso) begin : gi
      assign q[k] = ~i[k];
    end else begin : gn
      assign q[k] = 1'b0;
    end
  end
endmodule
module m_nohdr import p::*; (output logic [5:0] q);
  assign q = Arr[1] ^ Iso;
endmodule
module m_body (input logic i, output logic [5:0] q);
  import p::*;
  assign q = Arr[i];
endmodule
module m_qual (input logic i, output logic [5:0] q, output logic [3:0] r);
  assign q = p::Arr[i];
  assign r = p::Arr[0].addr;
endmodule
module m_comb import p::*; (input logic i, output logic [5:0] q);
  function automatic logic [5:0] pick(input logic x);
    return Arr[x];
  endfunction
  logic [5:0] t;
  always_comb t = Iso;
  assign q = pick(i) ^ t;
endmodule
module m_par import p::*; #(parameter pa_t L = Arr[1], parameter pa_t LA [2] = Arr) (output logic [5:0] q);
  assign q = L ^ LA[0];
endmodule
module dut (input logic [3:0] i, output logic [3:0] h0, output logic [3:0] h1, output logic [5:0] q [5], output logic [3:0] r);
  m_hdr #(.B(0)) u0 (.i(i), .q(h0));
  m_hdr #(.B(1)) u1 (.i(i), .q(h1));
  m_nohdr u2 (.q(q[0]));
  m_body u3 (.i(i[0]), .q(q[1]));
  m_qual u4 (.i(i[0]), .q(q[2]), .r(r));
  m_comb u5 (.i(i[0]), .q(q[3]));
  m_par u6 (.q(q[4]));
endmodule
