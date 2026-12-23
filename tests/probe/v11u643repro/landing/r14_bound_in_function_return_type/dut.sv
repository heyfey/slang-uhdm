module child #(parameter longint W = 4) (input logic w, output logic ow);
  assign ow = w;
endmodule
module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic wr);
  function automatic logic [W:0] f(input logic [9:0] a);
    return ~a;
  endfunction
  logic [9:0] v;
  assign v = f(d);
  child u (.w(v[0]), .ow(wr));
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule
