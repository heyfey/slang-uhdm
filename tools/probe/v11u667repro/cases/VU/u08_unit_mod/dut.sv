typedef struct { logic [3:0] sub [2]; logic f; } O;
module top(output logic o); O arr [2]; assign o = arr[1].f; endmodule
