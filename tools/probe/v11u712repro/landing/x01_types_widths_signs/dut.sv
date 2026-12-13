package q;
  localparam int P = 5;
  localparam int N = -3;
  localparam logic [7:0] B = 8'hA5;
  localparam bit [3:0] NB = 4'd9;
  localparam byte BY = -8'sd2;
  localparam longint LL = 64'sd1099511627776;
  localparam logic signed [11:0] SG = -12'sd7;
  localparam U = 6;
endpackage
package t;
  function int f_int(); f_int = q::P; endfunction
  function int f_neg(); f_neg = q::N; endfunction
  function logic [7:0] f_b(); f_b = q::B; endfunction
  function logic [15:0] f_wide(); f_wide = q::B; endfunction
  function bit [3:0] f_nb(); f_nb = q::NB; endfunction
  function byte f_by(); f_by = q::BY; endfunction
  function longint f_ll(); f_ll = q::LL; endfunction
  function logic signed [11:0] f_sg(); f_sg = q::SG; endfunction
  function int f_u(); f_u = q::U; endfunction
  function int f_sum(); f_sum = q::P + q::N; endfunction
endpackage
module leaf (output int a, output logic [7:0] b, output logic [15:0] w);
  assign a = t::f_int();
  assign b = t::f_b();
  assign w = t::f_wide();
endmodule
module dut (output int a0, a1, n, u, s, output logic [7:0] b0, b1, output logic [15:0] w0, w1,
            output bit [3:0] nb, output byte by, output longint ll, output logic signed [11:0] sg);
  leaf l0 (.a(a0), .b(b0), .w(w0));
  leaf l1 (.a(a1), .b(b1), .w(w1));
  assign n = t::f_neg();
  assign nb = t::f_nb();
  assign by = t::f_by();
  assign ll = t::f_ll();
  assign sg = t::f_sg();
  assign u = t::f_u();
  assign s = t::f_sum();
endmodule
