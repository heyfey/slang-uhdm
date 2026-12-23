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
module dut (output logic [15:0] o00, o01, output logic [15:0] o10, o11, output logic [15:0] o20, o21, output logic [15:0] o30, o31, output logic [15:0] o40, o41);
  child u1 (.s0(o00), .s1(o01));
  child u2 (.s0(o10), .s1(o11));
  child u3 (.s0(o20), .s1(o21));
  child u4 (.s0(o30), .s1(o31));
  child #(.N(3)) u5 (.s0(o40), .s1(o41));
endmodule
