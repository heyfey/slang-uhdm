package pk;
  function automatic int unsigned f_u(input int unsigned n);
    if (n > 32'd1) return unsigned'($clog2(n));
    else return 32'd1;
  endfunction
  function automatic int f_i(input int n);
    case (n)
      0: return 32'd7;
      1: return 5;
      2: return 32'h10;
      default: return -32'sd4;
    endcase
  endfunction
  function automatic bit [7:0] f_b(input bit s);
    return s ? 8'd200 : 8'd5;
  endfunction
  function automatic logic [7:0] f_l(input bit s);
    if (s) return 8'd9;
    return 8'd3;
  endfunction
  function automatic byte f_y(input int n);
    if (n == 0) return 8'd12;
    return 8'sd100;
  endfunction
endpackage
module leaf #(
  parameter int unsigned N = 32'd0,
  parameter int unsigned W = pk::f_u(N),
  parameter int A = pk::f_i(0),
  parameter int B = pk::f_i(1),
  parameter int C = pk::f_i(2),
  parameter int D = pk::f_i(3),
  parameter bit [7:0] E = pk::f_b(1'b0),
  parameter logic [7:0] F = pk::f_l(1'b1),
  parameter byte G = pk::f_y(0),
  parameter H = pk::f_u(1)
) (output logic [W-1:0] o, output logic [31:0] s);
  localparam int unsigned L = pk::f_u(0);
  function automatic int unsigned own(input int unsigned k);
    if (k == 0) return 32'd2;
    return k;
  endfunction
  localparam int unsigned M = own(0);
  assign o = '0;
  assign s = A + B + C + D + E + F + G + H + L + M;
endmodule
module top (output logic o0, output logic [3:0] o1, output logic [1:0] og,
            output logic [31:0] s0, s1, output logic [31:0] sg [2]);
  leaf u0 (.o(o0), .s(s0));
  leaf #(.N(10)) u1 (.o(o1), .s(s1));
  for (genvar i = 0; i < 2; i++) begin : g
    leaf #(.N(i)) u (.o(og[i]), .s(sg[i]));
  end
endmodule
