package p;
  function automatic int pk_one();
    return 1'b1;
  endfunction
endpackage
module sub #(parameter int W = 4) (output logic [W-1:0] o, output logic signed [W-1:0] so);
  function automatic int f_bin();
    return 4'b1010;
  endfunction
  function automatic int f_sbin();
    return 4'sb0110;
  endfunction
  function automatic int f_dec();
    return 4'd10;
  endfunction
  function automatic int unsigned f_ubin();
    return 2'b11;
  endfunction
  function automatic integer f_integer();
    return 3'b101;
  endfunction
  function automatic logic [7:0] f_vec();
    return 8'b00001111;
  endfunction
  assign o = f_bin();
  assign so = f_bin();
  wire [W-1:0] w1 = f_sbin();
  wire [W-1:0] w2;
  assign w2 = f_dec();
  wire [1:0] w3;
  assign w3 = f_ubin();
  wire [2:0] w4;
  assign w4 = f_integer();
  wire [7:0] w5;
  assign w5 = f_vec();
  wire w6;
  assign w6 = p::pk_one();
endmodule
module top(output logic [3:0] a, output logic signed [3:0] sa, output logic [7:0] b, output logic signed [7:0] sb);
  function automatic int g_bin();
    return 1'b1;
  endfunction
  sub u0(.o(a), .so(sa));
  sub #(.W(8)) u1(.o(b), .so(sb));
  wire x;
  assign x = g_bin();
  wire y;
  assign y = g_bin();
  int z;
  assign z = g_bin();
endmodule
