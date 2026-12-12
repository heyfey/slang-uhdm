package ap;
  typedef struct packed { logic v; logic [2:0] pad; } entry_t;
  typedef logic [3:0] word_t;
  typedef enum logic [1:0] { A, B, C } en_t;
  localparam int K = 3;
  typedef struct packed { logic [7:0] hdr; entry_t [K-1:0] arr; } pk_bundle_t;
endpackage
interface ifc #(parameter int N = 2);
  typedef struct packed { ap::entry_t [N-1:0] arr; } ib_t;
  ib_t s;
endinterface
module dut #(parameter int N = 4) (input logic [63:0] f, output logic [8:0] o);
  typedef logic [1:0] loc_t;
  typedef struct packed {
    logic [7:0] hdr;
    ap::entry_t [N-1:0] a0;
    ap::entry_t [N:1] a1;
    ap::word_t [2*N-1:0] a2;
    ap::en_t [$clog2(N):0] a3;
    ap::entry_t [ap::K-1:0] a4;
    ap::entry_t [0:N-1] a5;
    ap::word_t [N-1:0][1:0] a6;
    loc_t [N-1:0] a7;
    ap::entry_t [3:0] a8;
  } bundle_t;
  bundle_t b;
  ap::pk_bundle_t pb;
  if (1) begin : g
    typedef struct packed { ap::entry_t [N-1:0] arr; } gb_t;
    gb_t gs;
    assign gs = f[4*N-1:0];
    assign o[8] = gs.arr[0].v;
  end
  ifc #(.N(N)) u ();
  assign u.s = f[4*N-1:0];
  assign b = f;
  assign pb = f[19:0];
  assign o[7:0] = {b.a0[1].v, b.a1[1].v, b.a2[0][0], b.a3[0] == ap::B, b.a4[0].v, b.a5[0].v, b.a7[0][0], pb.arr[1].v ^ u.s.arr[0].v};
endmodule
module top(input logic [63:0] f, output logic [8:0] o0, output logic [8:0] o1);
  dut u0(.f(f), .o(o0));
  dut #(.N(2)) u1(.f(f), .o(o1));
endmodule
