using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Player : MonoBehaviour
{


    public Animator animator;
    public Rigidbody rb;
    public float speed = 5f;
    public float rotationSpeed = 10f;
    
    void Start()
    {

        rb = GetComponent<Rigidbody>();

        animator = GetComponentInChildren<Animator>();

        componentAlert();
        
    }

    // Update is called once per frame
    void Update()
    {

        float h = Input.GetAxis("Horizontal");
        float v = Input.GetAxis("Vertical");

        Vector3 moveDirection = new Vector3(h,0,v).normalized;
        Vector3 move = new Vector3(h,0,v) * speed *Time.deltaTime;
        transform.Translate(move,Space.World);

        if (moveDirection.magnitude > 0.1f)

        {


            Quaternion targetRotation = Quaternion.LookRotation(moveDirection);
            transform.rotation = Quaternion.Slerp (transform.rotation,targetRotation,rotationSpeed*Time.deltaTime);


        }



        if (animator != null)

        {

            bool isMoving = (h !=0 || v !=0);
            animator.SetBool("IsMoving", isMoving);


            //float speedMagnitude = new Vector3(h,0,v).magnitude;
            //animator.SetFloat("speed",speedMagnitude);

        }
        
    }



    void componentAlert ()

    {

        //Detect RigidBody

         if (rb == null ) 
        {

            Debug.Log("Missing Rigidbody");
        }

        else {Debug.Log("success RigidBody attached");}


        //Detect Animator

        if(animator == null)
        {

            Debug.Log("Missing Animator");
            

        }

        else
        {

            Debug.Log("succes Animator Attached - is in" + animator.gameObject.name);

        }

    }



}
