#! /bin/bash
#final test comment
PSQL="psql --username=freecodecamp --dbname=periodic_table -t -A -F, -c"
if [[ -z $1  ]]
then
    echo "Please provide an element as an argument."
    

#echo $($PSQL "SELECT * FROM elements")
#echo "***********************************************"
elif [[ $1 =~ [0-9]+$ ]]
then
    element=$($PSQL "SELECT * FROM elements WHERE atomic_number = $1") 
        if [[ -z $element ]]
        then
            echo "I could not find that element in the database."
        else
            echo $element | while IFS="," read atomic_number symbol name
        do
        #echo "$atomic_number ,, $symbol ,, $name"
        details=$($PSQL "SELECT atomic_mass,melting_point_celsius, boiling_point_celsius,types.type from properties INNER JOIN types USING(type_id) where atomic_number = $atomic_number")
        
        echo $details | while IFS="," read atomic_mass melting_point boiling_point type
        do
        echo -e "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point celsius and a boiling point of $boiling_point celsius."
        done
        done
        fi
elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
then
    element=$($PSQL "SELECT * FROM elements WHERE symbol = '$1'")
    if [[ -z $element ]]
        then
            echo "I could not find that element in the database."
    else
        echo $element | while IFS="," read atomic_number symbol name
        do
        #echo "$atomic_number ,, $symbol ,, $name"
        details=$($PSQL "SELECT atomic_mass,melting_point_celsius, boiling_point_celsius,types.type from properties INNER JOIN types USING(type_id) where atomic_number = $atomic_number")
        
        echo $details | while IFS="," read atomic_mass melting_point boiling_point type
        do
        echo -e "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point celsius and a boiling point of $boiling_point celsius."
        done
        done
    fi
elif [[ $1 =~ .* ]]
then
    element=$($PSQL "SELECT * FROM elements WHERE name = '$1'")
    if [[ -z $element ]]
        then
            echo "I could not find that element in the database."
    else
        echo $element | while IFS="," read atomic_number symbol name
        do
        #echo "$atomic_number ,, $symbol ,, $name"
        details=$($PSQL "SELECT atomic_mass,melting_point_celsius, boiling_point_celsius,types.type from properties INNER JOIN types USING(type_id) where atomic_number = $atomic_number")
        
        echo $details | while IFS="," read atomic_mass melting_point boiling_point type
        do
        echo -e "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point celsius and a boiling point of $boiling_point celsius."
        done
        done
    fi
fi


