program sub(output logic [7:0] bus);
  typedef enum logic [1:0] {KA, KB} k_t;
  assign bus[1:0] = KB;
  assign bus[7:2] = '0;
endprogram
module top(output logic [7:0] bus);
  sub u(.bus(bus));
endmodule
