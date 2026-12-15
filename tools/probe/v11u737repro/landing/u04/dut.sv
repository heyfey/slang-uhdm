package p;
  typedef struct packed {
    logic [1023:0] big;
    logic [127:0]  mid;
    logic [64:0]   w65;
    logic [63:0]   w64;
    logic [31:0]   w32;
    logic          one;
  } s_t;
  localparam s_t C1 = '{big: 1024'({64'h8000_0000}), mid: 128'({64'h1_0000_0000}), w65: 65'({64'hffff_ffff_ffff_ffff}),
                        w64: 64'({32'h8000_0000}), w32: 32'({16'h8000}), one: 1'b1};
  localparam s_t C2 = '{big: 1024'({64'h1, 64'h2}), mid: 128'({64'h3, 64'h4}), w65: 65'({1'b1, 64'h0}),
                        w64: 64'({32'h1, 32'h2}), w32: 32'({16'h1, 16'h2}), one: 1'b0};
  localparam s_t C3 = '{big: 1024'(64'h8000_0000), mid: 128'(32'd7), w65: 65'd5,
                        w64: 64'h8000_0000_0000_0000, w32: 32'hdead_beef, one: 1'b1};
  localparam s_t C4 = '{big: 1024'({64'd10, 64'd20, 64'd30}), mid: 128'({8'd200}), w65: 65'({8'sd5}),
                        w64: 64'({8'hff}), w32: 32'({8'hff}), one: 1'b1};
  localparam logic [1023:0] V1 = 1024'({64'h8000_0000});
  localparam logic [127:0]  V2 = 128'({64'h1, 64'h2});
  function automatic s_t build(input logic [31:0] x);
    s_t r;
    r = '{big: 1024'({64'h4000_0000}), mid: 128'({64'h9}), w65: 65'({64'h1}), w64: 64'({32'h2}), w32: x, one: 1'b1};
    return r;
  endfunction
  localparam s_t C5 = build(32'd3);
endpackage
module dut #(
  parameter p::s_t A = p::C1,
  parameter p::s_t B = p::C2,
  parameter p::s_t C = p::C3,
  parameter p::s_t D = p::C4,
  parameter p::s_t E = p::C5
) (output logic [1023:0] o [7], output logic [127:0] m [2]);
  assign o[0] = A.big;
  assign o[1] = B.big;
  assign o[2] = C.big;
  assign o[3] = D.big;
  assign o[4] = E.big;
  assign o[5] = p::V1;
  assign o[6] = 1024'({64'h8000_0000});
  assign m[0] = p::V2;
  assign m[1] = A.mid;
endmodule
