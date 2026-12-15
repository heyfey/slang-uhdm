module orv #(
  parameter int WIDTH = 2,
  parameter int N     = 20
)(
  input   logic [N-1:0][WIDTH-1:0]  i_data,
  output  logic [WIDTH-1:0]         o_result
);
  function automatic bit [N-1:0][15:0] get_sub_n_list(int n);
    bit [N-1:0][15:0] list;
    int               list_index;
    bit [15:0]        current_n;
    bit [15:0]        half_n;
    list        = '0;
    list_index  = 0;
    current_n   = 16'(n);
    while (current_n > 0) begin
      half_n  = current_n / 2;
      if ((current_n > 4) && (half_n <= 4)) begin
        list[list_index]  = half_n;
      end
      else if (current_n >= 4) begin
        list[list_index]  = 4;
      end
      else begin
        list[list_index]  = current_n;
      end
      current_n   -= list[list_index];
      list_index  += 1;
    end
    return list;
  endfunction
  function automatic int get_next_n(bit [N-1:0][15:0] sub_n_list);
    int next_n;
    next_n  = 0;
    for (int i = 0;i < N;++i) begin
      next_n  += ((sub_n_list[i] != 0) ? 1 : 0);
    end
    return next_n;
  endfunction
  localparam  bit [N-1:0][15:0] SUB_N_LIST  = get_sub_n_list(N);
  localparam  int               NEXT_N      = get_next_n(SUB_N_LIST);
  assign o_result = SUB_N_LIST[0][WIDTH-1:0] ^ WIDTH'(NEXT_N);
endmodule
module top (input logic [24:0][1:0] d, output logic [1:0] o0, output logic [1:0] o1, output logic [1:0] o2);
  if (1) begin : g
    orv #(.N(25)) u0 (.i_data(d), .o_result(o0));
    orv #(.N(25)) u1 (.i_data(d), .o_result(o1));
    orv #(.N(25)) u2 (.i_data(d), .o_result(o2));
  end
endmodule
