module child #(parameter int Depth = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic wr);
  function automatic logic f(input logic [9:0] a);
    logic [W:0] t;
    t = a;
    return t[0];
  endfunction
  child u (.w(f(d)), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
