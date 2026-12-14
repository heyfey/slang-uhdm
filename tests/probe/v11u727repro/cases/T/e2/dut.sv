module dut (output logic [15:0] s0, s1);
  localparam int N = 4;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    list[0] = 16'd3;
    if (n > 2) list[2] = 16'd1;
    list[1] = 16'd9;
    return list;
  endfunction
  localparam bit [N-1:0][15:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
endmodule
