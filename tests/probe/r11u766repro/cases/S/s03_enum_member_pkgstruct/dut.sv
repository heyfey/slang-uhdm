package pk;
  typedef enum logic [1:0] {
    EA,
    EB,
    EC
  } e_t;
  typedef struct packed {
    logic a;
    e_t   m;
  } st_t;
endpackage
module ma import pk::*; (input logic i, output logic [2:0] o);
  localparam st_t RST = '{a: 1'b0, m: EB};
  st_t q;
  assign q = RST;
  assign o = q ^ {i, 2'b0};
endmodule
module mz (input logic [1:0] i, output logic o);
  function automatic logic f(pk::e_t x);
    return x == pk::EA;
  endfunction
  assign o = f(pk::e_t'(i));
endmodule
module top (input logic [1:0] i, output logic [3:0] o);
  ma ua (.i(i[0]), .o(o[2:0]));
  mz uz (.i(i), .o(o[3]));
endmodule
