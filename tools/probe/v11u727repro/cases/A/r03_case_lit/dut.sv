module dut (output logic [15:0] s0, s1, s2);
  localparam int N = 4;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] l;
    l = '0;
    for (int i = 0; i < 4; ++i)
      case (i)
        0: l[i] = 16'd7;
        1: l[i] = 16'(n);
        default: l[i] = l[i-1] + 16'd1;
      endcase
    return l;
  endfunction
  localparam bit [N-1:0][15:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
  assign s2 = T[3];
endmodule
