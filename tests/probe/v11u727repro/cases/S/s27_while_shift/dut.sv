module dut (output logic [15:0] s0, s1, s2);
  localparam int N = 4;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] l;
    int cur;
    cur = n;
    l = '0;
    while (cur > 0) begin
      l[cur - 1] = 16'(cur);
      cur = cur - 1;
    end
    return l;
  endfunction
  localparam bit [N-1:0][15:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
  assign s2 = T[3];
endmodule
