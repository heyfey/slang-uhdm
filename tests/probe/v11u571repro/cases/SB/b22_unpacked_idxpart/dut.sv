module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] arr [8];
    logic [7:0] src [2];
    src[0] = 8'd1; src[1] = 8'd2;
    arr[off+:2] = src;
    return 8'd5;
  endfunction
  assign y = f(a);
endmodule
