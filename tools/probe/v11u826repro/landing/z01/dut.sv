package k_pkg;
  parameter int unsigned W = 4;
  parameter int N = 3;
  typedef logic [1:0] two_t;
  typedef logic signed [3:0] sfour_t;
  typedef enum logic [1:0] {IDLE, RUN, DONE} st_e;
  typedef struct packed {
    two_t   t;
    sfour_t s;
    st_e    e;
    logic   v;
  } in_t;
  parameter in_t IN_DEFAULT = '{t: 2'b10, s: 4'sd3, e: RUN, v: 1'b1};
  typedef struct packed {
    logic      a;
    in_t       i;
    in_t       j;
    logic [2:0] c;
  } out_t;
  localparam out_t OUT_DEFAULT = '{
    a: 1'b0,
    i: IN_DEFAULT,
    j: IN_DEFAULT,
    c: 3'd5
  };
  parameter logic [W-1:0]     A0 [2]     = '{4'd1, 4'd2};
  parameter logic [2*W-1:0]   A1 [2]     = '{8'd1, 8'd2};
  parameter logic [W+1:0]     A2 [N]     = '{6'd1, 6'd2, 6'd3};
  parameter logic [W/2:0]     A3 [N-1:0] = '{3'd1, 3'd2, 3'd3};
  parameter logic [(W-1):0]   A4 [0:N-1] = '{4'd1, 4'd2, 4'd3};
  parameter logic [$clog2(W):0] A5 [2]   = '{3'd1, 3'd2};
endpackage

interface bus_if import k_pkg::*; ();
  out_t o;
  in_t  i;
endinterface

module leaf import k_pkg::out_t, k_pkg::OUT_DEFAULT, k_pkg::A1; (output logic [7:0] q);
  out_t r;
  assign r = OUT_DEFAULT;
  assign q = A1[0];
endmodule

module top (output logic [7:0] q, output logic [3:0] p);
  import k_pkg::*;
  bus_if b ();
  leaf u_leaf (.q(q));
  assign b.o = OUT_DEFAULT;
  assign b.i = IN_DEFAULT;
  assign p = A0[1];
endmodule
