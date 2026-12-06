module leaf #(parameter int N = 2) (output logic [N*2-1:0] o);
  function automatic logic [N*2-1:0] mk();
    mk = '1;
  endfunction
  localparam logic [N*2-1:0] M = mk();
  assign o = M;
endmodule
module dut (output logic [9:0] o);
  localparam int A = 4;
  leaf #(.N(A + 1)) u (.o(o));
endmodule
