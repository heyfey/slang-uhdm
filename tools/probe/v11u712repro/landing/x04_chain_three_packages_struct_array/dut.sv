package base;
  localparam int C = 5;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } s_t;
  localparam s_t S = '{hi: 4'd2, lo: 4'd7};
  localparam int T [3] = '{10, 20, 30};
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  localparam e_t EV = E2;
endpackage
package mid;
  localparam int C = base::C;
  localparam int D = base::C * 2;
  function int f_c(); f_c = C; endfunction
  function int f_d(); f_d = D; endfunction
  function int f_bc(); f_bc = base::C; endfunction
endpackage
package top_pkg;
  localparam int C = mid::C;
  function int f_c(); f_c = C; endfunction
  function int f_mc(); f_mc = mid::C; endfunction
  function int f_md(); f_md = mid::D; endfunction
  function logic [3:0] f_s(); f_s = base::S.lo; endfunction
  function int f_t(); f_t = base::T[1]; endfunction
  function base::e_t f_e(); f_e = base::EV; endfunction
  function base::s_t f_whole(); f_whole = base::S; endfunction
endpackage
module dut (output int a, b, c, d, e, f, t, output logic [3:0] s, output base::e_t ev, output base::s_t sw, output int g);
  assign a = mid::f_c();
  assign b = mid::f_d();
  assign c = mid::f_bc();
  assign d = top_pkg::f_c();
  assign e = top_pkg::f_mc();
  assign f = top_pkg::f_md();
  assign s = top_pkg::f_s();
  assign t = top_pkg::f_t();
  assign ev = top_pkg::f_e();
  assign sw = top_pkg::f_whole();
  assign g = top_pkg::C + mid::D;
endmodule
