module c #(parameter int N = 1) (output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  parameter int P = f(N);
  assign y = 8'd1;
endmodule
module dut(output logic [7:0] y, z);
  c #(.N(5)) u (.y(y));
  c v (.y(z));
endmodule
