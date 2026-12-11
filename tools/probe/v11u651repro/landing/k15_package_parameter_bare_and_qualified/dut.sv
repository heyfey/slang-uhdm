package pk;
  typedef logic [7:0] w_t;
  typedef w_t ww_t;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  function automatic w_t fw(int a);
    return a + 1;
  endfunction
  function automatic int fi(int a);
    return a * 2;
  endfunction
  function automatic base_t fs(int a);
    return base_t'(a);
  endfunction
  function automatic e_t fe(int a);
    return a > 0 ? E1 : E0;
  endfunction
  localparam w_t PW = fw(2);
  localparam int PI = fi(2);
endpackage
module top(output logic [31:0] o);
  import pk::*;
  logic [31:0] x, y;
  assign x = PW;
  assign y = pk::PI;
  assign o = pk::PW;
endmodule
