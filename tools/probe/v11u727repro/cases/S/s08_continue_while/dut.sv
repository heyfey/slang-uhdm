module dut (output logic [15:0] s0, s1, s2);
  localparam int N = 4;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] l;
    int i;
    i = 0;
    l = '0;
    while (i < 4) begin
      i++;
      if (i == 2) continue;
      l[i - 1] = 16'(i);
    end
    return l;
  endfunction
  localparam bit [N-1:0][15:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
  assign s2 = T[3];
endmodule
