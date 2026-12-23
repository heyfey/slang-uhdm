interface tys;
  logic k;
  modport mp (input k);
endinterface
interface fif (tys t);
  logic v;
endinterface
interface fif2 (tys t, tys u);
  logic v;
endinterface
interface fifm (tys.mp t);
  logic v;
endinterface
module dut #(parameter int N = 1) (input logic a, output logic [9:0] o);
  tys ti();
  tys t();
  tys u();
  for (genvar i = 0; i < 3; ++i) begin : g3
    fif x(ti);
    assign x.v = a;
    assign o[i] = x.v;
  end
  for (genvar i = 0; i < 1; ++i) begin : gn
    if (N == 1) begin : gi
      for (genvar j = 0; j < 2; ++j) begin : gj
        fif x(t);
        assign x.v = a;
        assign o[3 + j] = x.v;
      end
    end
  end
  case (N)
    1: begin : gc
      fif2 y(t, u);
      fif2 z(.t(u), .u(ti));
      assign y.v = a;
      assign z.v = a;
      assign o[5] = y.v ^ z.v;
    end
    default: begin : gd
      assign o[5] = 1'b0;
    end
  endcase
  if (1) begin : gm
    tys lt();
    fifm m(t);
    fif w(lt);
    fif arr [2] (ti);
    assign m.v = a;
    assign w.v = a;
    assign arr[0].v = a;
    assign arr[1].v = a;
    assign o[6] = m.v ^ w.v ^ arr[1].v;
  end
  fif top(t);
  assign top.v = a;
  assign o[9:7] = {3{top.v}};
endmodule
