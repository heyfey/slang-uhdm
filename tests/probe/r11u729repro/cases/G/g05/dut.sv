module sub #(parameter int K = 3) (output logic [7:0] o);
  function automatic logic [7:0] f();
    logic [7:0] r;
    r = 0;
    for (int i = 0; i < 2; i++) r[K + i] = 1'b1;
    return r;
  endfunction
  localparam logic [7:0] P = f();
  assign o = P;
endmodule
module dut (output logic [7:0] o1, o2);
  sub #(.K(1)) a (.o(o1));
  sub #(.K(5)) b (.o(o2));
endmodule
