package wp;
  typedef struct packed {
    logic [63:0] a;
    logic [63:0] b;
    logic [71:0] c;
  } wide_t;
  typedef struct packed {
    logic one;
  } bit_t;
  function automatic wide_t mkWide(input logic [63:0] seed);
    wide_t w;
    w.a = seed;
    w.b = 64'hFFFF_0000_FFFF_0000;
    w.c = 72'd1;
    return w;
  endfunction
  function automatic bit_t mkBit();
    bit_t b;
    b.one = 1'b1;
    return b;
  endfunction
  localparam wide_t W0 = mkWide(64'd5);
  localparam wide_t W1 = mkWide(64'd9);
  localparam bit_t  B0 = mkBit();
endpackage
module leaf #(
    parameter wp::wide_t PW = wp::W0,
    parameter wp::bit_t  PB = wp::B0,
    parameter wp::wide_t PK = wp::W0
) (input logic in, output logic [7:0] o);
  assign o = PW.a[7:0] ^ PK.a[7:0] ^ {8{PB.one & in}};
endmodule
module dut (input logic in, output logic [7:0] o [3], output logic [7:0] p, q);
  for (genvar g = 0; g < 3; g++) begin : G
    leaf #(.PW(wp::W1)) l (.in(in), .o(o[g]));
  end
  leaf #(.PB(wp::B0)) lp (.in(in), .o(p));
  leaf lq (.in(in), .o(q));
endmodule
