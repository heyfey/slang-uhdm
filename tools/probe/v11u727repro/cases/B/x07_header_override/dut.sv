module child #(parameter bit [3:0][15:0] SUB = {16'd1, 16'd2, 16'd3, 16'd4}) (output logic [15:0] o0);
  function automatic bit [3:0][15:0] g(bit [3:0][15:0] s);
    return s;
  endfunction
  localparam bit [3:0][15:0] A = g(SUB);
  assign o0 = A[1];
endmodule
module dut (output logic [15:0] a, b);
  child #(.SUB({16'd9, 16'd8, 16'd7, 16'd6})) u1 (.o0(a));
  child u2 (.o0(b));
endmodule
