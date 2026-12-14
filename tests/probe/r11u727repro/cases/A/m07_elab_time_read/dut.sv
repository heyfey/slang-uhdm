module dut (output logic [15:0] s0, output logic [1:0] w2);
  localparam int N = 5;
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
  localparam bit [N-1:0][15:0] SUB2 = gsl(N);
  assign s0 = SUB2[0];
  logic [SUB2[0]-1:0] w;
  assign w = '1;
  assign w2 = w[1:0];
endmodule
