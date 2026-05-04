sig Train {}

sig Sensor {}

sig Barrier {
  status: one State
}

abstract sig State {}
one sig Opened, Closed extends State {}

fact Safety {
    no Train implies Barrier.status = Closed
}

run {} 
