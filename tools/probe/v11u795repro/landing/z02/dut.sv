module dut #(parameter int P = 2) (input logic [7:0] s, output logic [7:0] o [10]);
  function automatic logic [7:0] f(int n);
    if (n == 2) return 8'd7;
    return 8'd5;
  endfunction
  function automatic int g(int n, int m);
    if (n >= 1 && m < 4) return 1;
    else return 0;
  endfunction
  function automatic int h(int n);
    int r;
    if (n > 1) r = 4;
    else r = 6;
    return r;
  endfunction
  function automatic int q(int n);
    case (n)
      1: begin
        if (n == 1) return 31;
        return 32;
      end
      2: return 33;
    endcase
    return 34;
  endfunction
  function automatic int u(int n);
    if (!n) return 50;
    return 51;
  endfunction
  assign o[0] = f(2);
  assign o[1] = f(3);
  assign o[2] = f(P);
  assign o[3] = f(s);
  assign o[4] = g(1, 2);
  assign o[5] = g(0, 2);
  assign o[6] = h(2);
  assign o[7] = q(1);
  assign o[8] = q(3);
  assign o[9] = u(0);
  for (genvar i = 0; i < 2; i++) begin : gl
    logic [7:0] w;
    assign w = f(i + 2);
  end
endmodule
