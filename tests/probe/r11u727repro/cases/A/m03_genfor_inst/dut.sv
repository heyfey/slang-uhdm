module child #(parameter int N = 5) (output logic [15:0] s0, s1);
  function automatic bit [N-1:0][15:0] gsl(int n);
    bit [N-1:0][15:0] list;
    int list_index;
    bit [15:0] current_n;
    bit [15:0] half_n;
    list = '0; list_index = 0; current_n = 16'(n);
    while (current_n > 0) begin
      half_n = current_n / 2;
      if ((current_n > 4) && (half_n <= 4)) list[list_index] = half_n;
      else if (current_n >= 4)             list[list_index] = 4;
      else                                 list[list_index] = current_n;
      current_n  -= list[list_index];
      list_index += 1;
    end
    return list;
  endfunction
  localparam bit [N-1:0][15:0] SUB = gsl(N);
  assign s0 = SUB[0];
  assign s1 = SUB[1];
endmodule
module dut (output logic [15:0] a0 [3], a1 [3]);
  for (genvar g = 0; g < 3; g++) begin : gb
    child #(.N(4 + g)) u (.s0(a0[g]), .s1(a1[g]));
  end
endmodule
